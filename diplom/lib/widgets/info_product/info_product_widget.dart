import 'package:diplom/Theme/app_text_style.dart';
import 'package:flutter/material.dart';

class InfoProductWidget extends StatelessWidget {
  const InfoProductWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('О приложении'),
      ),
      body: ListView(
        physics: BouncingScrollPhysics(),
        children: [
          _HeaderInfoProductWidget()
        ],
      ),
    );
  }
}

class _HeaderInfoProductWidget extends StatelessWidget {
  const _HeaderInfoProductWidget ({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 25,),
          Text(
            'Здравствуйте, дорогие пользователи.\nВас приветствует автор мобильного приложения - "Yosef".\nСервис  предназначен помочь Вам подобрать оптимальный набор товаров при шоппинге.\nВы составляете список видов товаров, предоставляете каждому виду приоритет по шкале от 1 до 10 баллов, задаёте ограничения на количество товара каждого вида (минимальное и максимальное число единиц). После вычислений имеете оптимальный набор: сколько единиц товара каждого вида Вам следует приобрести, чтобы получить наивысшую общую оценку по заданной приоритетности.\nМобильное приложение получило своё название в честь Пророка Иосифа, сына Иакова, который спас Египет от последствий неурожая своей мудростью.',
            style: AppTextStyle.infoProductTextStyle,),
          SizedBox(height: 25,),
          _MyContactWidget(),
          SizedBox(height: 25,), 
        ],
      ),
    );
  }
}

class _MyContactWidget extends StatelessWidget {
  const _MyContactWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      width: double.infinity,
      color: Colors.blue,
      child: Column(
        children: [
          Align(
            alignment: Alignment.center,
            child: Text(
              'Контактная информация',
              style: null,)),
          Row(
            children: [
              Text('Номер телефона: +7 (917) 414 77 52')
            ],),
          Row(
            children: [
              Flexible(
                child: FittedBox(
                  child: Text('xxxАдрес электронной почты: ratmirgataullin101@gmail.com')),
              )
            ],)
        ],
      ),

    );
  } 
}