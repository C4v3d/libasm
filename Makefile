NAME		= libasm.a

BUILD_PATH	= build
SRCS		= ft_strlen.s
OBJ			= $(SRCS:%.s=$(BUILD_PATH)/%.o)

NASM		= nasm
NASMFLAGS	= -f elf64

all: $(NAME)

$(NAME): $(OBJ)
	ar rcs $@ $^

$(BUILD_PATH)/%.o: %.s
	@mkdir -p $(@D)
	$(NASM) $(NASMFLAGS) $< -o $@

clean:
	@rm -rf $(BUILD_PATH)

fclean: clean
	@rm -f $(NAME)

re: fclean all

.PHONY: all clean fclean re
