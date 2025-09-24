import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:game_main_menu/data/mappers/car_status_mapper.dart';
import 'package:game_main_menu/domain/entities/currencies.dart';

part 'car.freezed.dart';

enum CarStatusType {
  /// Выгружен
  unloaded,

  /// Загружен
  uploaded,
}

/// По условиям ТЗ
@freezed
abstract class Car with _$Car {
  const Car._();

  const factory Car({
    /// Уникальный id машины
    required int id,

    /// Наименование рендера авто
    required String imageName,

    /// Основная часть номера
    required String number,

    /// Регион
    required String region,

    /// Страна (RU, UA, BY, KZ, BR)
    required String country,

    /// Название машины
    @Default('') String model,

    /// Пробег в км
    required int mileage,

    /// Топливо в литрах
    required int fuel,

    /// Может быть 0 или 1
    /// 0 - означает статус “Выгружен“ на основном экране и “Загрузить Т/С“ в меню управления
    /// 1 - означает статус “Загружен” на основном экране и “Выгрузить Т/С“ в меню управления
    required int status,

    /// Стоимость
    required int price,

    /// Сколько осталось часов у временной машины.
    /// Если -1, то плашку с таймером не отображать
    /// Если остаток времени менее часа, всё равно отправлять “1”
    required int leftTime,
  }) = _Car;

  /// Тип статуса
  CarStatusType get statusType => CarStatusMapper.fromId(status);

  /// Флаг временной машины
  bool get isTemporary => leftTime > 0;

  /// Валюта
  /// На текущий момент всегда рубли
  CurrencyType get currency => CurrencyType.rusRuble;
}
