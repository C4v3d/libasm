NAME		= libasm

BUILD_PATH	= build
SRCS		= main.c
OBJ			= $(SRCS:%.c=$(BUILD_PATH)/%.o)

LIB_PATH	= ./lib
LIBASM		= $(LIB_PATH)/libasm.a

CC			= cc
CFLAGS		= -Wall -Werror -Wextra
MAKEFLAGS	+= --no-print-directory

all: $(NAME)

$(NAME): $(OBJ) $(LIBASM)
	@$(CC) $(OBJ) $(LIBASM) -o $@

$(LIBASM): FORCE
	@$(MAKE) -C $(LIB_PATH)

$(BUILD_PATH)/%.o: %.c
	@mkdir -p $(@D)
	@$(CC) $(CFLAGS) -I$(LIB_PATH) -c $< -o $@

clean:
	@rm -rf $(BUILD_PATH)
	@$(MAKE) -C $(LIB_PATH) clean

fclean: clean
	@rm -f $(NAME)
	@$(MAKE) -C $(LIB_PATH) fclean

re: fclean all

FORCE:

.PHONY: all clean fclean re FORCE
