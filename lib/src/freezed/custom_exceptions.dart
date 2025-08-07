import 'dart:io';

import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'custom_exceptions.freezed.dart';

@freezed
class CustomExceptions with _$CustomExceptions {
  const factory CustomExceptions.requestCancelled() = RequestCancelled;

  const factory CustomExceptions.unauthorisedRequest() = UnauthorisedRequest;

  const factory CustomExceptions.notAllowed() = NotAllowed;

  const factory CustomExceptions.badRequest() = BadRequest;

  const factory CustomExceptions.badCertificate() = BadCertificate;

  const factory CustomExceptions.notFound(String reason) = NotFound;

  const factory CustomExceptions.methodNotAllowed() = MethodNotAllowed;

  const factory CustomExceptions.notAcceptable() = NotAcceptable;

  const factory CustomExceptions.requestTimeout() = RequestTimeout;

  const factory CustomExceptions.sendTimeout() = SendTimeout;

  const factory CustomExceptions.conflict() = Conflict;

  const factory CustomExceptions.internalServerError() = InternalServerError;

  const factory CustomExceptions.notImplemented() = NotImplemented;

  const factory CustomExceptions.serviceUnavailable() = ServiceUnavailable;

  const factory CustomExceptions.noInternetConnection() = NoInternetConnection;

  const factory CustomExceptions.formatException() = FormatException;

  const factory CustomExceptions.unableToProcess() = UnableToProcess;

  const factory CustomExceptions.defaultError(String error) = DefaultError;

  const factory CustomExceptions.unexpectedError() = UnexpectedError;

  static CustomExceptions getDioException(error) {
    if (error is Exception) {
      try {
        CustomExceptions networkExceptions;
        if (error is DioException) {
          switch (error.type) {
            case DioExceptionType.cancel:
              networkExceptions = const CustomExceptions.requestCancelled();
              break;
            case DioExceptionType.connectionTimeout:
              networkExceptions = const CustomExceptions.requestTimeout();
              break;
            case DioExceptionType.unknown:
              networkExceptions = const CustomExceptions.noInternetConnection();
              break;
            case DioExceptionType.connectionError:
              networkExceptions = const CustomExceptions.noInternetConnection();
              break;
            case DioExceptionType.receiveTimeout:
              networkExceptions = const CustomExceptions.sendTimeout();
              break;
            case DioExceptionType.badCertificate:
              networkExceptions = const CustomExceptions.badRequest();
              break;
            case DioExceptionType.badResponse:
              switch (error.response?.statusCode) {
                case 400:
                  networkExceptions = const CustomExceptions.badRequest();
                  break;
                case 401:
                  networkExceptions =
                      const CustomExceptions.unauthorisedRequest();
                  break;
                case 403:
                  networkExceptions = const CustomExceptions.notAllowed();
                  break;
                case 404:
                  networkExceptions = const CustomExceptions.notFound(
                    'Die angeforderte Prüfung oder Datei konnte nicht gefunden werden. Möglicherweise existiert sie nicht oder ist derzeit nicht erreichbar.',
                  );
                  break;
                case 409:
                  networkExceptions = const CustomExceptions.conflict();
                  break;
                case 408:
                  networkExceptions = const CustomExceptions.requestTimeout();
                  break;
                case 500:
                  networkExceptions =
                      const CustomExceptions.internalServerError();
                  break;
                case 503:
                  networkExceptions =
                      const CustomExceptions.serviceUnavailable();
                  break;
                default:
                  final int? responseCode = error.response?.statusCode;
                  networkExceptions = CustomExceptions.defaultError(
                    'Ein ungültiger Statuscode wurde empfangen: $responseCode',
                  );
              }
              break;
            case DioExceptionType.sendTimeout:
              networkExceptions = const CustomExceptions.sendTimeout();
              break;
          }
        } else if (error is SocketException) {
          networkExceptions = const CustomExceptions.noInternetConnection();
        } else {
          networkExceptions = const CustomExceptions.unexpectedError();
        }
        return networkExceptions;
      } on FormatException catch (_) {
        return const CustomExceptions.formatException();
      } catch (_) {
        return const CustomExceptions.unexpectedError();
      }
    } else {
      if (error.toString().contains('is not a subtype of')) {
        return const CustomExceptions.unableToProcess();
      } else {
        return const CustomExceptions.unexpectedError();
      }
    }
  }

  static String getErrorMessage(CustomExceptions networkExceptions) {
    String errorMessage = '';
    networkExceptions.when(
      notImplemented: () {
        errorMessage = 'Der angeforderte Endpunkt wurde nicht gefunden.';
      },
      requestCancelled: () {
        errorMessage = 'Die Anfrage wurde abgebrochen.';
      },
      internalServerError: () {
        errorMessage = 'Ein interner Serverfehler ist aufgetreten.';
      },
      notFound: (String reason) {
        errorMessage = reason;
      },
      serviceUnavailable: () {
        errorMessage = 'Der Service war nicht erreichbar.';
      },
      methodNotAllowed: () {
        errorMessage = 'Fehlerhafte Anfrageart des Clients.';
      },
      badRequest: () {
        errorMessage = 'Die Anfrage des Clients war fehlerhaft.';
      },
      unauthorisedRequest: () {
        errorMessage =
            'Die Anfrage wurde nicht erfolgreich autorisiert. Entweder Sie besitzen nicht die notwendigen Berechtigungen oder die gespeicherten Anmeldedaten Ihres Accounts sind nicht mehr gültig. Bitte melden Sie sich über die Einstellungen der App erneut an.';
      },
      unexpectedError: () {
        errorMessage = 'Es ist ein unerwarteter Fehler aufgetreten.';
      },
      requestTimeout: () {
        errorMessage =
            'Die Anfrage konnte nicht innerhalb der vom Server erlaubten Zeitspanne verarbeitet werden.';
      },
      noInternetConnection: () {
        errorMessage =
            'Keine Verbindung mit dem Internet. Bitte prüfen Sie ihre Verbindung.';
      },
      conflict: () {
        errorMessage = 'Die Anfrage wurde unter falschen Annahmen gestellt.';
      },
      sendTimeout: () {
        errorMessage =
            'Die Anfrage konnte nicht innerhalb der vom Client erlaubten Zeitspanne gesendet werden.';
      },
      unableToProcess: () {
        errorMessage =
            'Die vom Server empfangenen Daten konnten nicht verarbeitet werden.';
      },
      defaultError: (String error) {
        errorMessage = error;
      },
      formatException: () {
        errorMessage = 'Es ist ein unerwarteter Fehler aufgetreten';
      },
      notAcceptable: () {
        errorMessage =
            'Die angeforderte Ressource steht nicht in der gewünschten Form zur Verfügung.';
      },
      notAllowed: () {
        errorMessage =
            'Die angeforderte Prüfung wurde von der Cloud nicht freigegeben. Möglicherweise wurde diese bereits auf einem anderen Gerät heruntergeladen.';
      },
      badCertificate: () {
        errorMessage = 'Das Zertifikat ist ungültig.';
      },
    );
    return errorMessage;
  }
}
