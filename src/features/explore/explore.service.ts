import { BadRequestException, Injectable } from '@nestjs/common';
import { PrismaService } from 'prisma/prisma.service';
import { createContentDto } from './dto/createContent.dto';
import { Admin } from '@prisma/client';
import { editContentDto } from './dto/editContent.dto';

@Injectable()
export class ExploreService {
  constructor(private prisma: PrismaService) {}

  async createExploreContent(data: createContentDto, adminId: number) {
    const findAdmin = await this.prisma.admin.findFirst({
      where: {
        id: adminId,
      },
    });

    const new_content = await this.prisma.exploreContent.create({
      data: {
        ...data,
        createdBy: findAdmin.firstname,
      },
    });

    return {
      message: 'Content Created Successfully',
      data: new_content,
    };
  }

  async getExploreContent(type: string) {
    const getAllContent = await this.prisma.exploreContent.findMany({
      where: { type },
      orderBy: { id: 'desc' },
    });

    return {
      message: 'Content Fetched Successfully',
      data: getAllContent,
    };
  }

  async getCategorizedContent() {
    const getAllContent = await this.prisma.exploreContent.findMany({
      orderBy: { id: 'desc' },
    });

    const categorizedContent = {
      ads: [],
      video: [],
      photo: [],
    };

    getAllContent.forEach((content) => {
      if (content.type === 'ads') {
        categorizedContent.ads.push(content);
      } else if (content.type === 'video') {
        categorizedContent.video.push(content);
      } else if (content.type === 'photo') {
        categorizedContent.photo.push(content);
      }
    });

    return {
      message: 'Content Fetched Successfully',
      data: categorizedContent,
    };
  }

  async editContent(id: number, data: editContentDto) {
    const get_content = await this.prisma.exploreContent.findFirst({
      where: {
        id,
      },
    });

    if (get_content == null) {
      throw new BadRequestException('Content Not Found');
    }

    const edit_content = await this.prisma.exploreContent.update({
      where: {
        id,
      },
      data: {
        ...data,
      },
    });

    return {
      message: 'Content Edited Successfully',
      data: edit_content,
    };
  }

  async getSingleContent(id: number) {
    const get_content = await this.prisma.exploreContent.findFirst({
      where: {
        id,
      },
    });

    return {
      message: 'Content Fetched Successfully',
      data: get_content,
    };
  }

  async deleteContent(id: number) {
    const get_content = await this.prisma.exploreContent.findFirst({
      where: {
        id,
      },
    });

    if (get_content == null) {
      throw new BadRequestException('Content Not Found');
    }

    const delete_content = await this.prisma.exploreContent.delete({
      where: {
        id,
      },
    });
  }
}
