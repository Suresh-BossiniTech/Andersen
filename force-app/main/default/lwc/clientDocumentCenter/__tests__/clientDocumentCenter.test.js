import { createElement } from 'lwc';
import ClientDocumentCenter from 'c/clientDocumentCenter';
import getEngagementsWithFiles from '@salesforce/apex/ClientDocumentCenterCtrl.getEngagementsWithFiles';
import getEngagementFiles from '@salesforce/apex/ClientDocumentCenterCtrl.getEngagementFiles';

// Mock Apex methods
jest.mock('@salesforce/apex/ClientDocumentCenterCtrl.getEngagementsWithFiles', () => ({
    default: jest.fn()
}));

jest.mock('@salesforce/apex/ClientDocumentCenterCtrl.getEngagementFiles', () => ({
    default: jest.fn()
}));

describe('c-client-document-center', () => {
    let element;

    beforeEach(() => {
        element = createElement('c-client-document-center', {
            is: ClientDocumentCenter
        });
        document.body.appendChild(element);
    });

    afterEach(() => {
        document.body.removeChild(element);
    });

    it('should render the component', () => {
        expect(element).toBeTruthy();
    });

    it('should load engagements when connected', async () => {
        const engagementsMock = [
            { engagementId: '1', engagementName: 'Engagement 1' }
        ];
        getEngagementsWithFiles.mockResolvedValue(engagementsMock);

        await element.loadEngagements();

        return Promise.resolve().then(() => {
            expect(element.gridData).toEqual([
                {
                    label: 'Engagement 1',
                    engagementId: '1',
                    _children: []
                }
            ]);
        });
    });

    it('should handle row toggle and load engagement files', async () => {
        const engagementsMock = [
            { engagementId: '1', engagementName: 'Engagement 1' }
        ];
        const filesMock = [
            { fileName: 'File 1', fileType: 'pdf', uploadedBy: 'User 1', uploadedDate: '2020-01-01' }
        ];

        getEngagementsWithFiles.mockResolvedValue(engagementsMock);
        getEngagementFiles.mockResolvedValue(filesMock);

        await element.loadEngagements();

        const treeGrid = element.shadowRoot.querySelector('lightning-tree-grid');
        treeGrid.dispatchEvent(
            new CustomEvent('toggle', {
                detail: { name: '1', isExpanded: true }
            })
        );

        return Promise.resolve().then(() => {
            expect(element.gridData[0]._children).toEqual(filesMock);
        });
    });

    it('should handle load more engagements', async () => {
        const engagementsMock = [
            { engagementId: '1', engagementName: 'Engagement 1' }
        ];
        getEngagementsWithFiles.mockResolvedValue(engagementsMock);

        await element.loadEngagements();

        const loadMoreButton = element.shadowRoot.querySelector('div[style="cursor: pointer; color: #6da8ec"]');
        loadMoreButton.click();

        return Promise.resolve().then(() => {
            expect(element.offset).toBe(10);
        });
    });

    it('should handle errors when loading engagements', async () => {
        const errorMock = { body: { message: 'Error loading engagements' } };
        getEngagementsWithFiles.mockRejectedValue(errorMock);

        await element.loadEngagements();

        return Promise.resolve().then(() => {
            expect(element.error).toEqual(errorMock);
        });
    });
});