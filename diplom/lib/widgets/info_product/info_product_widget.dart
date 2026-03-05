import 'package:diplom/Theme/app_images.dart';
import 'package:diplom/Theme/app_text_style.dart';
import 'package:flutter/material.dart';

class InfoProductWidget extends StatelessWidget {
  const InfoProductWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text('О приложении'),
      // ),
      body: ListView(
        physics: BouncingScrollPhysics(),
        children: [
          _HeaderInfoProductWidget(),
          _MyContactWidget(),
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
            'Здравствуйте, дорогие пользователи.\nСервис "Yosef"  предназначен помочь Вам подобрать оптимальный набор товаров при шоппинге.\nВы составляете список видов товаров, предоставляете каждому виду приоритет по шкале от 1 до 10 баллов, задаёте ограничения на количество товара каждого вида (минимальное и максимальное число единиц). После вычислений имеете оптимальный набор: сколько единиц товара каждого вида Вам следует приобрести, чтобы получить наивысшую общую оценку по заданной приоритетности.\nМобильное приложение получило своё название в честь Пророка Иосифа, сына Иакова, который спас Египет от последствий неурожая своей мудростью.',
            style: AppTextStyle.infoProductTextStyle,),
          SizedBox(height: 25,),

        ],
      ),
    );
  }
}

class _MyContactWidget extends StatelessWidget {

  final List<_MyContactRowData> contactRow = [
    _MyContactRowData(
      icon: Icons.phone,
      text: '+7 (917) 414 77 52',),

    _MyContactRowData(
      icon: Icons.mail,
      text: 'ratmirgataullin101@mail.com',),

  ];

  _MyContactWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: Column(
        children: [
          Align(
            alignment: Alignment.center,
            child: 
            Text(
              'Контактная информация',
              style: AppTextStyle.infoProductTextStyle,)),
            SizedBox(height: 10,),
            Text(
              'При желании связаться с нашей командой оставляем номер телефона,адрес электронной почты и ссылку на наш телеграм.',
              style: AppTextStyle.infoProductTextStyle),
            SizedBox(height: 10,),
            ...contactRow.map((data) => _MyContactRowWidget(data: data)),
            Container(
              child: Image(image: AppImages.qr),
            ),
            SizedBox(height: 50,),
        ],
      ),
    );
  } 
}

class _MyContactRowData {
  final IconData icon;
  final String text;

  _MyContactRowData({required this.icon, required this.text});
}

class _MyContactRowWidget extends StatelessWidget {
  final _MyContactRowData data;
  const _MyContactRowWidget({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Icon(data.icon),
            SizedBox(width: 15,),
            Expanded(
              child: Text(
                data.text,
                style: AppTextStyle.infoProductTextStyle,),),
          ],
        ),
        SizedBox(height: 10,)
      ],
    );
  }
}

