import 'package:flutter/material.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/card_management/card_management.dart';

class TransferCardWidget extends StatefulWidget {
  final String walletValue;
  final String cardNumber;
  final ValueChanged<TransferDirection>? onDirectionChanged;

  const TransferCardWidget({
    super.key,
    required this.walletValue,
    required this.cardNumber,
    this.onDirectionChanged,
  });

  @override
  State<TransferCardWidget> createState() => _TransferCardWidgetState();
}

class _TransferCardWidgetState extends State<TransferCardWidget> with SingleTickerProviderStateMixin {
  TransferDirection _direction = TransferDirection.walletToCard;
  late AnimationController _animationController;
  late Animation<double> _rotationAnimation;
  late Animation<Offset> _topSlideAnimation;
  late Animation<Offset> _bottomSlideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    _rotationAnimation =
        Tween<double>(
          begin: 0.0,
          end: 0.5,
        ).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeInOut,
          ),
        );

    _topSlideAnimation =
        Tween<Offset>(
          begin: Offset.zero,
          end: const Offset(0, 1.15),
        ).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeInOut,
          ),
        );

    _bottomSlideAnimation =
        Tween<Offset>(
          begin: Offset.zero,
          end: const Offset(0, -1.15),
        ).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeInOut,
          ),
        );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _swapDirection() async {
    if (_animationController.isAnimating) return;

    if (_direction == TransferDirection.walletToCard) {
      await _animationController.forward();
      setState(() {
        _direction = TransferDirection.cardToWallet;
      });
      _animationController.reset();
    } else {
      await _animationController.forward();
      setState(() {
        _direction = TransferDirection.walletToCard;
      });
      _animationController.reset();
    }

    widget.onDirectionChanged?.call(_direction);
  }

  TransferItem get _walletItem => TransferItem(
    label: 'From WiCash Wallet',
    value: widget.walletValue,
    icon: AppAssets.colorSvg(
      iconUrl: AppIcons.menuPayments,
      color: AppColors.white,
    ),
    iconBackgroundColor: AppColors.primary,
    valueStyle: semiBoldStyle,
  );

  TransferItem get _cardItem => TransferItem(
    label: 'To Card',
    value: widget.cardNumber,
    icon: AppAssets.masterSvg,
    iconBackgroundColor: AppColors.lightSilver,
    valueStyle: regularStyle,
  );

  @override
  Widget build(BuildContext context) {
    final topItem = _direction == TransferDirection.walletToCard ? _walletItem : _cardItem;
    final bottomItem = _direction == TransferDirection.walletToCard ? _cardItem : _walletItem;

    return Stack(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SlideTransition(
              position: _topSlideAnimation,
              child: _TransferCard(item: topItem),
            ),
            const SizedBox(height: 12),
            SlideTransition(
              position: _bottomSlideAnimation,
              child: _TransferCard(item: bottomItem),
            ),
          ],
        ),
        Positioned(
          right: 20,
          top: 0,
          bottom: 0,
          child: _ExchangeButton(
            onTap: _swapDirection,
            rotationAnimation: _rotationAnimation,
          ),
        ),
      ],
    );
  }
}

class _TransferCard extends StatelessWidget with AppContextMixin {
  final TransferItem item;

  const _TransferCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: c.sizes.width(context),
      constraints: const BoxConstraints(minHeight: 75),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(c.sizes.radius20),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.07),
            blurRadius: 40,
            offset: const Offset(0, 20),
          ),
        ],
      ),
      child: Row(
        spacing: 12,
        children: [
          Container(
            height: 48,
            width: 48,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: item.iconBackgroundColor,
              borderRadius: BorderRadius.circular(c.sizes.radius14),
            ),
            child: Center(child: item.icon),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 6,
              children: [
                Text(
                  item.label,
                  style: mediumStyle.copyWith(
                    color: AppColors.subtitle,
                    fontSize: c.sizes.fontSize10,
                  ),
                ),
                Text(
                  item.value,
                  style: item.valueStyle.copyWith(
                    color: AppColors.black,
                    fontSize: c.sizes.fontSize14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ExchangeButton extends StatelessWidget {
  final VoidCallback onTap;
  final Animation<double> rotationAnimation;

  const _ExchangeButton({
    required this.onTap,
    required this.rotationAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: RotationTransition(
        turns: rotationAnimation,
        child: Container(
          height: 66,
          width: 66,
          padding: const EdgeInsets.all(4.0),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.white,
            border: Border.all(color: const Color(0xffD2DFF5)),
            boxShadow: [
              BoxShadow(
                color: AppColors.black.withValues(alpha: 0.07),
                blurRadius: 40,
                offset: const Offset(0, 20),
              ),
            ],
          ),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary,
            ),
            child: Center(child: AppAssets.exchangeSvg),
          ),
        ),
      ),
    );
  }
}

class TransferItem {
  final String label;
  final String value;
  final Widget icon;
  final Color iconBackgroundColor;
  final TextStyle valueStyle;

  const TransferItem({
    required this.label,
    required this.value,
    required this.icon,
    required this.iconBackgroundColor,
    required this.valueStyle,
  });
}
